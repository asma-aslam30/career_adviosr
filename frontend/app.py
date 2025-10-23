# # import streamlit as st
# # import requests

# # API_URL = "http://127.0.0.1:8000/recommend/"

# # st.set_page_config(page_title="AI Career Path Advisor", layout="centered")
# # st.title("💡 AI Career Path Advisor (MVP)")

# # name = st.text_input("Name")
# # education = st.text_input("Education")
# # interests = st.text_input("Interests")
# # skills = st.text_area("Skills (comma separated)", placeholder="Python, SQL, Machine Learning")

# # if st.button("🔍 Get Recommendations"):
# #     if not name or not skills:
# #         st.warning("Name aur skills provide karna zaroori hai.")
# #     else:
# #         payload = {
# #             "name": name,
# #             "skills": [s.strip() for s in skills.split(",") if s.strip()],
# #             "education": education,
# #             "interests": interests
# #         }
# #         try:
# #             r = requests.post(API_URL, json=payload, timeout=10)
# #             r.raise_for_status()
# #             data = r.json()
# #             st.success(f"Recommendations for {data['student']}:")
# #             for rec in data["recommendations"]:
# #                 st.markdown(f"**{rec['career']}** — Match: {rec['match_score']}% — Avg Salary: ${rec['avg_salary']}")
# #         except Exception as e:
# #             st.error("API call failed. Backend chal raha hai kya? Error: " + str(e))


# import streamlit as st
# import requests

# API_URL = "http://127.0.0.1:8000/recommend/"

# st.set_page_config(page_title="AI Career Path Advisor", layout="centered")
# st.title("💡 AI Career Path Advisor (MVP)")

# name = st.text_input("Name")
# education = st.text_input("Education (e.g., Bachelors, Masters, PhD)")
# interests = st.text_input("Interests")
# skills = st.text_area("Skills (comma separated)", placeholder="Python, SQL, Machine Learning")
# experience = st.number_input("Years of Experience", min_value=0, value=0, step=1)

# if st.button("🔍 Get Recommendations"):
#     if not name or not skills:
#         st.warning("Name aur skills provide karna zaroori hai.")
#     else:
#         payload = {
#             "name": name,
#             "skills": [s.strip() for s in skills.split(",") if s.strip()],
#             "education": education,
#             "interests": interests,
#             "experience": experience
#         }
#         try:
#             r = requests.post(API_URL, json=payload, timeout=10)
#             r.raise_for_status()
#             data = r.json()
#             st.success(f"Recommendations for {data['student']}:")
#             for rec in data["recommendations"]:
#                 st.markdown(f"**{rec['career']}** — Match: {rec['match_score']}% — Estimated Salary: ${rec['estimated_salary']}")
#         except Exception as e:
#             st.error("API call failed. Backend chal raha hai kya? Error: " + str(e))



import streamlit as st
import requests

API_URL = "http://127.0.0.1:8000/recommend/"

st.set_page_config(page_title="AI Career Path Advisor", layout="centered")
st.title("💡 AI Career Path Advisor (MVP)")

name = st.text_input("Name")
education = st.text_input("Education (e.g., Bachelors, Masters, PhD)")
interests = st.text_input("Interests")
skills = st.text_area("Skills (comma separated)", placeholder="Python, SQL, Machine Learning")
experience = st.number_input("Years of Experience", min_value=0, value=0, step=1)

if st.button("🔍 Get Recommendations"):
    if not name or not skills:
        st.warning("Name aur skills provide karna zaroori hai.")
    else:
        payload = {
            "name": name,
            "skills": [s.strip() for s in skills.split(",") if s.strip()],
            "education": education,
            "interests": interests,
            "experience": experience
        }
        try:
            r = requests.post(API_URL, json=payload, timeout=10)
            r.raise_for_status()
            data = r.json()
            st.success(f"Recommendations for {data['student']}:")
            for rec in data["recommendations"]:
                st.markdown(f"**{rec['career']}** — Match: {rec['match_score']}% — Estimated Salary: ${rec['estimated_salary']}")
        except Exception as e:
            st.error("API call failed. Backend chal raha hai kya? Error: " + str(e))