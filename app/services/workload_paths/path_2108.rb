# frozen_string_literal: true

module WorkloadPaths
  class Path2108
    INDEX = 2108
    MODEL_OFFSETS = [27, 101, 159, 179, 85, 165, 107, 198, 195, 138, 116, 21].freeze
    SALT = 12620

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
