package org.isetn.repository;

import org.isetn.entities.Absence;
import org.isetn.entities.Etudiant;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.rest.core.annotation.RepositoryRestResource;

import java.util.List;

@RepositoryRestResource
public interface AbsenceRepository extends JpaRepository<Absence, Long> {
    List<Absence> findByEtudiant(Etudiant etudiant);
    
    @Query("SELECT a.matiere.intMat, SUM(a.nha) FROM Absence a WHERE a.etudiant = ?1 GROUP BY a.matiere")
    List<Object[]> getTotalAbsencesByMatiere(Etudiant etudiant);
}