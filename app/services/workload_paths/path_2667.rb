# frozen_string_literal: true

module WorkloadPaths
  class Path2667
    INDEX = 2667
    MODEL_OFFSETS = [7, 173, 92, 157, 87, 66, 198, 4].freeze
    SALT = 43508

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
