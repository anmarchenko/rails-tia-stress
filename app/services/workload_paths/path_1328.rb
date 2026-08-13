# frozen_string_literal: true

module WorkloadPaths
  class Path1328
    INDEX = 1328
    MODEL_OFFSETS = [133, 16, 64, 88, 61, 91, 127, 14, 25].freeze
    SALT = 26089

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
