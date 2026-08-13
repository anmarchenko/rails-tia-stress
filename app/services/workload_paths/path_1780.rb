# frozen_string_literal: true

module WorkloadPaths
  class Path1780
    INDEX = 1780
    MODEL_OFFSETS = [140, 25, 7, 192, 1, 80, 167, 179, 172, 12, 116, 0].freeze
    SALT = 40208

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
