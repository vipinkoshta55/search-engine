from typing import List
from sentence_transformers import SentenceTransformer
import numpy as np

class SortSourceService():
    def __init__(self):
        self.embedding_model = SentenceTransformer("all-MiniLM-L6-v2")

    def sort_scourses(self, query: str, search_result: List[dict]):
      relevant_docs = []
      query_embedding = self.embedding_model.encode(query)
    
      for res in search_result:
        if "content" in res and res["content"]:  # Ensure content exists
                res["embedding"] = self.embedding_model.encode(res["content"]).tolist()


                similarity = float(np.dot(query_embedding, res["embedding"]) / (
                    np.linalg.norm(query_embedding) * np.linalg.norm(res["embedding"])
                ))
                res['relevance_score'] = similarity 

                if similarity > 0.3:
                    relevant_docs.append(res)
     
      relevant_docs = sorted(relevant_docs, key=lambda x: x['relevance_score'], reverse=True)
      return relevant_docs
               