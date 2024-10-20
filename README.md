# Lecture Note Taking Setup

Using typst, a typst template to imitate the look of latex, inkscape for figures and custom scripts for managing notes, figures and shortcuts to make note taking more efficient.

## Repository Structure 

#### Proposition 1:

```
university/
    semester-1/
    semester-2/
        course-1/
        course-2/
            figures/
            utils/
            skript.pdf
            skript.typ
    current-course/
```
        
#### Proposition 2:

```
university/
    shared/
        template.typ
        tempalte.pdf
    course-1/
    course-2/
        figures/
        utils/
        skript.pdf
        skript.typ
    current-course/ 
```

Proposition 2 has a shallower file structure, which I prefer. The current course feature would be nicer here since it's a bit more difficult to navigate a single folder with all courses.

### Course independence 

I would want to have the ability to host a single course independently from all others inside a public repository if I want to. This will happen in case I want to share my notes publicly.

The template and some core styling utilities can probably be shared between courses so they would be put inside the shared directory.

## Course Structure

Proposition 1:

```
course-1/
    info.yaml
    figures/
    utils/
        utils.pdf
        utils.typ
    skript.pdf
    skript.typ
```

Selfexplanatory

## Current Course

The ```current-course/``` directory should be a symbol link to the current course.

# Typst Web vs Local

The big advantages of tyspt web are collaboration and live preview. Collaboration on local devices seems to be limited to the paid program. The live preview however can be imitated using zathura as the pdf viewer. I'll reconfigure some of my setup to make this as aesthetic as possible.
