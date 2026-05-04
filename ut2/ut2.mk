all: chr.cmo intr.cmo str.cmo lst.cmo fld.cmo sbt.cmo cmb2.cmo crtp.cmo rpl.cmo
mod: ut2.cma
modx: ut2.cmxa
%.cmi: %.mli
	ocamlc -c $<
%.cmo: %.ml %.cmi
	ocamlc -c $<
%.cmo: %.ml
	ocamlc -c $<
ut2.cma: chr.cmo intr.cmo str.cmo lst.cmo fld.cmo sbt.cmo cmb2.cmo crtp.cmo rpl.cmo
	ocamlc -a -o $@ $^
%.cmx: %.ml
	ocamlopt -c $<
%.cmx: %.ml %.cmi
	ocamlopt -c $<
ut2.cmxa: chr.cmx intr.cmx str.cmx lst.cmx fld.cmx sbt.cmx cmb2.cmx crtp.cmx rpl.cmx
	ocamlopt -a -o $@ $^
mod_uninstall:
	@echo "sudo rm $(shell ocamlc -where)/ut2/*.cm[ioxa]"
	@echo "sudo rmdir $(shell ocamlc -where)/ut2/"
modx_install:
	mkdir -p _ut2
	cp *.o *.cmx *.cmxa _ut2/
	@echo "sudo cp _ut2/*.o _ut2/*.cm{x,xa} $(shell ocamlc -where)/ut2/"
mod_install:
	mkdir -p _ut2
	cp *.cm[ioxa] _ut2/
	@echo "sudo cp -rf _ut2/ $(shell ocamlc -where)/ut2"
man_rem_install:
	@echo "sudo rm -rf $(shell ocamlc -where)/doc/ut2/*.*"
	@echo "sudo rmdir $(shell ocamlc -where)/doc/ut2/"
	@echo "sudo rmdir $(shell ocamlc -where)/doc/"
man_install:
	@echo "sudo mkdir -p $(shell ocamlc -where)/doc"
	@echo "sudo cp -rf _man/ $(shell ocamlc -where)/doc/ut2"
man: chr.cmi intr.cmi str.cmi lst.cmi fld.cmi sbt.cmi cmb2.cmi crtp.cmi rpl.cmi
	mkdir -p _man
	ocamldoc -html -d _man chr.mli intr.mli str.mli lst.mli fld.mli sbt.mli cmb2.mli crtp.mli rpl.mli
#o3: chr.cmi intr.cmi str.cmi lst.cmi fld.cmi sbt.cmi cmb2.cmi crtp.cmi rpl.cmi
#	mkdir -p _man
#	ocamldoc -man -d _man chr.mli intr.mli str.mli lst.mli fld.mli sbt.mli cmb2.mli crtp.mli rpl.mli
dep:
	ocamldep *.ml *.mli > $@
clean:
	$(RM) dep
	$(RM) chr.cmo
	$(RM) intr.cmo
	$(RM) lst.cmo
	$(RM) str.cmo
	$(RM) chr.cmi
	$(RM) intr.cmi
	$(RM) str.cmi
	$(RM) lst.cmi
	$(RM) ut2.cma
	$(RM) _man/Chr.html
	$(RM) _man/index_attributes.html
	$(RM) _man/index_classes.html
	$(RM) _man/index_class_types.html
	$(RM) _man/index_exceptions.html
	$(RM) _man/index_extensions.html
	$(RM) _man/index.html
	$(RM) _man/index_methods.html
	$(RM) _man/index_modules.html
	$(RM) _man/index_module_types.html
	$(RM) _man/index_types.html
	$(RM) _man/index_values.html
	$(RM) _man/Intr.html
	$(RM) _man/Lst.html
	$(RM) _man/Str.html
	$(RM) _man/style.css
	$(RM) _man/type_Chr.html
	$(RM) _man/type_Intr.html
	$(RM) _man/type_Lst.html
	$(RM) _man/type_Str.html
	$(RM) chr.o
	$(RM) intr.o
	$(RM) lst.o
	$(RM) str.o
	$(RM) ut2.a
	$(RM) chr.cmx
	$(RM) intr.cmx
	$(RM) lst.cmx
	$(RM) str.cmx
	$(RM) ut2.cmxa
	$(RM) _man/Fld.html
	$(RM) _man/type_Fld.html
	$(RM) _man/Cmb2.html
	$(RM) _man/Sbt.html
	$(RM) _man/type_Cmb2.html
	$(RM) _man/type_Sbt.html
	$(RM) _man/Crtp.html
	$(RM) _man/type_Crtp.html
	$(RM) _man/Rpl.html
	$(RM) _man/type_Rpl.html
	mkdir -p _man
	rmdir _man/
	$(RM) fld.cmi
	$(RM) fld.cmo
	$(RM) fld.cmx
	$(RM) fld.o
	$(RM) sbt.cmi
	$(RM) sbt.cmo
	$(RM) sbt.cmx
	$(RM) cmb2.cmi
	$(RM) cmb2.cmo
	$(RM) cmb2.cmx
	$(RM) crtp.cmi
	$(RM) crtp.cmo
	$(RM) crtp.cmx
	$(RM) cmb2.o
	$(RM) crtp.o
	$(RM) sbt.o
	$(RM) rpl.cmi
	$(RM) rpl.cmo
	$(RM) rpl.cmx
	$(RM) rpl.o
#
#$(RM) _man/access.3o _man/access_o.3o _man/add_last.3o _man/ass_repl.3o
#$(RM) _man/c.3o _man/cart_prod_filter.3o _man/cart_prod_filter_map.3o
#$(RM) _man/cart_prod_filter_map_fold.3o _man/cart_prod_fold.3o
#$(RM) _man/cart_prod_map.3o _man/Chr.3o _man/cmb2.3o _man/Cmb2.3o
#$(RM) _man/cmb2_filter.3o _man/cmb2_fold.3o _man/cmb2_lst.3o _man/cmb2_map.3o
#$(RM) _man/cn.3o _man/c_o.3o _man/contains_sub.3o _man/count_sub.3o
#$(RM) _man/Crtp.3o _man/div.3o _man/eq.3o _man/fld.3o _man/Fld.3o
#$(RM) _man/fld_lf.3o _man/fld_rt2.3o _man/fld_rt.3o _man/gt.3o _man/i.3o
#$(RM) _man/idt.3o _man/imk.3o _man/Intr.3o _man/Lst.3o _man/lst_rem.3o
#$(RM) _man/lt.3o _man/mem_ass.3o _man/mem_ass_rem.3o _man/minus.3o _man/mk.3o
#$(RM) _man/mult.3o _man/mv_fst.3o _man/next.3o _man/next_for.3o _man/plus.3o
#$(RM) _man/prev.3o _man/rem_f.3o _man/replace.3o _man/replace_exn.3o
#$(RM) _man/replace_opt.3o _man/rev.3o _man/Rpl.3o _man/Sbt.3o
#$(RM) _man/shift_lft.3o _man/shift_rgh.3o _man/Str.3o _man/sub_index.3o
#$(RM) _man/sub_indices.3o _man/t.3o _man/xmk.3o _man/zero.3o
#
# ocamldep *.ml *.mli >> ut2.mk
chr.cmo : \
    chr.cmi
chr.cmx : \
    chr.cmi
chr.cmi :
cmb2.cmo : \
    cmb2.cmi
cmb2.cmx : \
    cmb2.cmi
cmb2.cmi :
crtp.cmo : \
    crtp.cmi
crtp.cmx : \
    crtp.cmi
crtp.cmi :
fld.cmo : \
    fld.cmi
fld.cmx : \
    fld.cmi
fld.cmi :
intr.cmo : \
    intr.cmi
intr.cmx : \
    intr.cmi
intr.cmi :
lst.cmo : \
    lst.cmi
lst.cmx : \
    lst.cmi
lst.cmi :
sbt.cmo : \
    sbt.cmi
sbt.cmx : \
    sbt.cmi
sbt.cmi :
str.cmo : \
    str.cmi
str.cmx : \
    str.cmi
str.cmi :
chr.cmo : \
    chr.cmi
chr.cmx : \
    chr.cmi
chr.cmi :
cmb2.cmo : \
    cmb2.cmi
cmb2.cmx : \
    cmb2.cmi
cmb2.cmi :
crtp.cmo : \
    crtp.cmi
crtp.cmx : \
    crtp.cmi
crtp.cmi :
fld.cmo : \
    fld.cmi
fld.cmx : \
    fld.cmi
fld.cmi :
intr.cmo : \
    intr.cmi
intr.cmx : \
    intr.cmi
intr.cmi :
lst.cmo : \
    lst.cmi
lst.cmx : \
    lst.cmi
lst.cmi :
rpl.cmo : \
    rpl.cmi
rpl.cmx : \
    rpl.cmi
rpl.cmi :
sbt.cmo : \
    sbt.cmi
sbt.cmx : \
    sbt.cmi
sbt.cmi :
str.cmo : \
    str.cmi
str.cmx : \
    str.cmi
str.cmi :
