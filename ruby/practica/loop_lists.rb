

request_req = [{id: 1, requirement_id: 1, request_id: 1, tipo: 1},
                {id: 2, requirement_id: 2, request_id: 1, tipo: 1},
              {id: 3, requirement_id: 3, request_id: 1, tipo: 1},
            {id: 4, requirement_id: 4, request_id: 1, tipo: 1},
          {id: 5, requirement_id: 5, request_id: 1, tipo: 1},
        {id: 6, requirement_id: 6, request_id: 1, tipo: 1},
       {id: 7, requirement_id: 7, request_id: 1, tipo: 1},
      {id: 8, requirement_id: 8, request_id: 2, tipo: 2}]

requirement = [{id: 1, description: "Carta dirigida al director"},
              {id: 2, description: "CV en extenso"},
            {id: 3, description: "Concentrado curricular"},
          {id: 4, description: "Docs probatorios"},
        {id: 5, description: "Carta del proponente"},
      {id: 6, description: "Plan de trabajo"},
    {id: 7, description: "Opinión de los inv"},
  {id: 8, description: "Logros alcanzados"}]

request = [{id:1, description: "Nuevo ingreso", code: "NI"},
        {id:2, description: "Recontratación", code: "RC"}]



#filtra hashes con mismo request_id
requirement_query = request_req.select { |h| h[:request_id] == 1}

#extrae los requirement_id de dicho request en un array
requirementsid = requirement_query.map { |requirid| requirid[:requirement_id] }

#itera sobre el array de requirement el numero de veces de la longitud del requirement array
requirementsid.length.times do
  requirements = requirement.select { |h| h[:id] == requirementsid.shift}
  #extrae las descripciones de cada requirement
  req = requirements.map { |h| h[:description] }
  p req
end








#Lo de aqui abajo son pruebas que hice con los tipos de loops

#while requirementsid.empty?
  #requirement.select { |h| h[:id] == requirementsid.shift}
 # p requirement
#end





#id de nuevo ingrose de tabla request como parametro    
#luego transformar el campo de request_id por su descripcion en request y requirement_id por su descripcion en requirement

#p requirement_query
#p requirementsid

