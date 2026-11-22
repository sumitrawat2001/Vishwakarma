# Vishwakarma — Project Report

**Project:** Smart House & Construction Planner  
**Report date:** 23 October 2026  
**Purpose:** Project overview and presentation reference

## 1. Project overview

Vishwakarma is a web application for early-stage house and construction planning. It brings together a room planner, indicative materials and cost calculators, solar and rainwater estimators, project saving, reports, and an educational simulation area.

The application is intended to help users explore initial planning choices. Its calculations and visualizations are preliminary and are not a replacement for advice or approval from licensed construction professionals or local authorities.

## 2. Problem and proposed solution

Early house planning involves several related questions: how to arrange rooms, what materials might be needed, what a preliminary budget could look like, and whether solar or rainwater systems may be worth exploring. Vishwakarma puts these early-stage tools in one place so users can enter assumptions, review indicative results, and save project concepts for later.

## 3. Main features

- **User accounts and dashboard:** Users can sign in and access planning modules from a central workspace.
- **House planner:** Users can enter plot details, add rooms, adjust room dimensions, and review plot, built-up, and open-area figures.
- **2D layout:** The planner draws the room layout in the browser using SVG, with HTML, CSS, and JavaScript for the surrounding interface and interactions.
- **Interactive 3D view:** Three.js renders a browser-based 3D scene using WebGL. The view includes room structures and basic furniture, with controls for rotation, zoom, roof visibility, furniture style, and floor selection.
- **Materials and construction cost:** Calculator pages provide preliminary estimates based on user inputs and the app's planning formulas.
- **Solar and rainwater planning:** Calculators estimate potential solar output and rainwater collection from entered assumptions.
- **Construction Simulation Lab:** Users can explore material, load, rainwater, solar, cost, and what-if scenarios. Results are intended for learning and preliminary comparison.
- **Saved projects and reports:** Users can save and revisit project concepts and generate project reports, including PDF output.
- **Construction resources:** Authenticated APIs support records such as labour, materials, equipment, tasks, expenses, documents, and invoices.
- **Support assistant:** The project includes a support interface with built-in project knowledge and calculator-backed answers. Broader AI responses can be enabled through optional server-side configuration.

## 4. Technology stack

| Area | Technologies |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Page templates | Flask and Jinja |
| Backend | Python and Flask |
| 2D planning | SVG, HTML, CSS, and JavaScript |
| 3D visualization | Three.js and browser WebGL |
| Database | MongoDB through Flask-PyMongo and PyMongo |
| Resource fallback | Local JSON file store when MongoDB is unavailable for construction resources |
| PDF reports | ReportLab |
| Configuration | `python-dotenv` and environment variables |
| Production serving | Gunicorn |

**Blender is not currently used.** The live interactive 3D view is generated in the browser by Three.js.

## 5. How the backend works

1. A user interacts with a page or submits a calculator or simulation form.
2. JavaScript sends the input to a Flask page route or JSON API endpoint.
3. Flask validates and processes the request, then calls the relevant application logic or planning formula.
4. For API requests, Flask returns a JSON response; the frontend updates the result on screen.
5. Project and account data use the configured data stores. Construction resource APIs use MongoDB when available and can use a local JSON repository as a fallback.
6. Project report routes prepare a browser report or PDF response for download.

For example, the rainwater calculator sends roof-area and rainfall assumptions to the backend. The backend calculates an indicative collection amount and returns the result for display.

## 6. Progress completed

- Implemented the core Flask web application and its page structure.
- Added account access, dashboard, planner, calculators, simulation features, project pages, reports, and support interface.
- Implemented the browser-based 2D room layout and interactive Three.js 3D view.
- Improved the current 3D presentation with adjusted lighting, shadows, color rendering, camera framing, and touch-friendly pointer controls.
- Documented the existing regression-test run: `python -m unittest tests.test_auth_store` completed with **27 tests passing**.
- Verified JavaScript syntax with `node --check` after the 3D updates.

## 7. Current scope and limitations

- Estimates are approximate and depend on user inputs and the formulas/rates configured in the application.
- The 3D scene is a planning visualization, not an architectural or structural model.
- The load simulation is educational and must not be used to make structural safety decisions.
- The current 3D objects are generated by application code; Blender models or GLB assets have not been integrated.
- AI support beyond built-in project knowledge depends on optional server-side AI configuration.
- Final layouts, quantities, budgets, structural decisions, and compliance must be verified by the appropriate licensed professionals and local authorities.

## 8. Suggested presentation demo

1. Open the dashboard and introduce the available planning modules.
2. Open the planner, add a room, and show the 2D layout.
3. Switch to 3D View; drag to rotate and use the scroll wheel or touch gestures to zoom.
4. Open one calculator, such as cost, solar, or rainwater, and explain that its result is indicative.
5. Show the Simulation Lab and saved projects or report output.
6. Close by explaining the preliminary-planning scope and the need for professional verification.

## 9. Short presentation summary

> Vishwakarma is a Flask-based smart house and construction planning web application. It combines an SVG-based 2D planner, a Three.js/WebGL interactive 3D view, indicative material and cost estimates, solar and rainwater calculators, a Simulation Lab, saved projects, and PDF reports. Its purpose is to support early planning and exploration, not to replace professional design or engineering review.
