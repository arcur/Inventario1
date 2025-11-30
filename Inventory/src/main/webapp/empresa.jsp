<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>información de empresa</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">
<link href="css/menu.css" rel="stylesheet">

</head>
<body>
<!-- Menú lateral -->
	<jsp:include page="includes/menu.jsp"></jsp:include>
	
	<div class="content">
		<div class="header-main">Acerca de Nosotros</div>
		
		<div class="container mt-4">
			<div class="row justify-content-center">
				<div class="col-lg-10 text-center">

					<div class="card shadow-sm p-4 mb-5">
						<div class="card-body">
							<h1 class="card-title text-center text-primary fw-bold mb-4">ElectroMax</h1>
							<p class="card-text text-muted text-center">
								Ofreciendo soluciones tecnológicas de calidad que se adaptan a las necesidades de cada cliente, con un enfoque en la innovación y el servicio.
							</p>
						</div>
					</div>
					
					<div class="row justify-content-center g-4">
						<div class="col-md-5">
							<div class="circle-card shadow-sm bg-primary text-white p-4">
								<h4 class="fw-bold mb-3">Nuestra Misión</h4>
								<p>Proveer equipos de cómputo y soluciones tecnológicas de alta calidad para satisfacer las necesidades de todos nuestros clientes, ofreciendo alternativas accesibles para personas de bajos recursos y opciones de última generación para usuarios exigentes.</p>
							</div>
						</div>
						<div class="col-md-5">
							<div class="circle-card shadow-sm bg-secondary text-white p-4">
								<h4 class="fw-bold mb-3">Nuestra Visión</h4>
								<p>Ser la empresa líder en la comercialización de equipos de cómputo en el país, reconocida por la calidad de nuestros productos, la excelencia en el servicio y por brindar acceso inclusivo a la tecnología.</p>
							</div>
						</div>
					</div>

				</div>
			</div>
		</div>
	</div>

</body>
</html>