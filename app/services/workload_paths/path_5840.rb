# frozen_string_literal: true

module WorkloadPaths
  class Path5840
    INDEX = 5840
    MODEL_OFFSETS = [70, 88, 61, 9, 136, 109, 39, 17, 6, 123, 25].freeze
    SALT = 86055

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
