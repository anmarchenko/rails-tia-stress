# frozen_string_literal: true

module WorkloadPaths
  class Path5893
    INDEX = 5893
    MODEL_OFFSETS = [191, 139, 197, 146, 74, 92].freeze
    SALT = 73086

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
