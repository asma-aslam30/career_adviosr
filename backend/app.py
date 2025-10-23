# from fastapi import FastAPI
# from pydantic import BaseModel
# from typing import List
# from db import fetch_all_careers, insert_student, save_recommendation

# app = FastAPI()

# class StudentInput(BaseModel):
#     name: str
#     skills: List[str]
#     education: str = ""
#     interests: str = ""

# @app.post("/recommend/")
# def recommend(data: StudentInput):
#     sid = insert_student(data.name, data.skills, data.education, data.interests)
#     careers = fetch_all_careers()

#     recommendations = []
#     for c in careers:
#         required = [s.strip().lower() for s in c["required_skills"].split(",")]
#         student_skills = [s.strip().lower() for s in data.skills]

#         common = len(set(student_skills).intersection(required))
#         denom = len(required) if len(required) > 0 else 1
#         score = round((common / denom) * 100, 2)

#         if score > 0:
#             recommendations.append({
#                 "career": c["title"],
#                 "career_id": c["id"],
#                 "match_score": score,
#                 "avg_salary": c["avg_salary"]
#             })
#             save_recommendation(sid, c["id"], score)

#     recommendations = sorted(recommendations, key=lambda x: x["match_score"], reverse=True)
#     return {"student": data.name, "recommendations": recommendations}


from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List
from db import fetch_all_careers, insert_student, save_recommendation

app = FastAPI()

class StudentInput(BaseModel):
    name: str
    skills: List[str]
    education: str = ""
    interests: str = ""
    experience: int = 0

@app.post("/recommend/")
def recommend(data: StudentInput):
    try:
        # Insert student into database
        sid = insert_student(data.name, data.skills, data.education, data.interests, data.experience)
        careers = fetch_all_careers()

        recommendations = []
        for c in careers:
            required = [s.strip().lower() for s in c["required_skills"].split(",")]
            student_skills = [s.strip().lower() for s in data.skills]

            common = len(set(student_skills).intersection(required))
            denom = len(required) if len(required) > 0 else 1
            score = round((common / denom) * 100, 2)

            # Salary adjustment based on education and experience
            education_lower = data.education.lower()
            if 'phd' in education_lower:
                edu_bonus = 40000
            elif 'master' in education_lower:
                edu_bonus = 20000
            elif 'bachelor' in education_lower:
                edu_bonus = 0
            else:
                edu_bonus = -10000  # Penalty for unspecified education

            exp_bonus = data.experience * 5000
            estimated_salary = c["avg_salary"] + edu_bonus + exp_bonus
            estimated_salary = max(50000, min(300000, estimated_salary))  # Reasonable bounds

            if score > 0:
                recommendations.append({
                    "career": c["title"],
                    "career_id": c["id"],
                    "match_score": score,
                    "estimated_salary": estimated_salary  # Return adjusted salary
                })
                save_recommendation(sid, c["id"], score)

        recommendations = sorted(recommendations, key=lambda x: x["match_score"], reverse=True)[:5]  # Top 5
        return {"student": data.name, "recommendations": recommendations}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Internal Server Error: {str(e)}")