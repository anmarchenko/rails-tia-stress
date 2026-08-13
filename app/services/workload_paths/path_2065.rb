# frozen_string_literal: true

module WorkloadPaths
  class Path2065
    INDEX = 2065
    MODEL_OFFSETS = [132, 7, 36, 64, 41, 47, 199, 79, 27, 146, 100, 38].freeze
    SALT = 91511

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
