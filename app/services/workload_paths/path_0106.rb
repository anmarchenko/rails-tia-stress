# frozen_string_literal: true

module WorkloadPaths
  class Path0106
    INDEX = 106
    MODEL_OFFSETS = [105, 124, 159, 130, 66, 177, 192, 38].freeze
    SALT = 60305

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
