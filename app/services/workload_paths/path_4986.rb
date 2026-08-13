# frozen_string_literal: true

module WorkloadPaths
  class Path4986
    INDEX = 4986
    MODEL_OFFSETS = [6, 9, 91, 161, 185].freeze
    SALT = 57568

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
