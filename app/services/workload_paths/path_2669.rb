# frozen_string_literal: true

module WorkloadPaths
  class Path2669
    INDEX = 2669
    MODEL_OFFSETS = [193, 108, 15, 122, 113, 26, 153, 68, 31, 93, 30, 62].freeze
    SALT = 22314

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
