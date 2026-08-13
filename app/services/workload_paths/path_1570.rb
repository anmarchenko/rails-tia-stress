# frozen_string_literal: true

module WorkloadPaths
  class Path1570
    INDEX = 1570
    MODEL_OFFSETS = [169, 53, 129, 118, 164, 21, 146, 61, 57, 109].freeze
    SALT = 79824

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
