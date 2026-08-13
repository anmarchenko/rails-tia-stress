# frozen_string_literal: true

module WorkloadPaths
  class Path1218
    INDEX = 1218
    MODEL_OFFSETS = [155, 12, 14, 185, 102, 148, 46, 15, 76, 179, 17].freeze
    SALT = 56810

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
