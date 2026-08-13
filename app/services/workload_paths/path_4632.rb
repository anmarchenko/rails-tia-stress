# frozen_string_literal: true

module WorkloadPaths
  class Path4632
    INDEX = 4632
    MODEL_OFFSETS = [47, 146, 31, 175, 72, 84].freeze
    SALT = 28186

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
