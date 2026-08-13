# frozen_string_literal: true

module WorkloadPaths
  class Path5430
    INDEX = 5430
    MODEL_OFFSETS = [29, 37, 20, 137, 58, 59].freeze
    SALT = 62519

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
