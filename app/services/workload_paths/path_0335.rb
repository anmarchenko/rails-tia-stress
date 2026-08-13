# frozen_string_literal: true

module WorkloadPaths
  class Path0335
    INDEX = 335
    MODEL_OFFSETS = [39, 25, 155, 118, 69, 134, 103, 5, 90, 104, 52, 80].freeze
    SALT = 83857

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
