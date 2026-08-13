# frozen_string_literal: true

module WorkloadPaths
  class Path2493
    INDEX = 2493
    MODEL_OFFSETS = [113, 127, 0, 192, 39, 16, 98, 177, 68, 133, 92, 55].freeze
    SALT = 91459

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
