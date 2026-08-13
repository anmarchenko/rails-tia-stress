# frozen_string_literal: true

module WorkloadPaths
  class Path2542
    INDEX = 2542
    MODEL_OFFSETS = [141, 59, 82, 49, 84, 181, 106, 0, 22].freeze
    SALT = 39933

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
