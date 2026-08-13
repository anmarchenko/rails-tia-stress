# frozen_string_literal: true

module WorkloadPaths
  class Path4124
    INDEX = 4124
    MODEL_OFFSETS = [180, 123, 23, 116, 156, 184, 127, 36, 188].freeze
    SALT = 56594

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
