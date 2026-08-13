# frozen_string_literal: true

module WorkloadPaths
  class Path3878
    INDEX = 3878
    MODEL_OFFSETS = [5, 103, 77, 146, 91, 35, 105, 182, 88, 152].freeze
    SALT = 62076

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
