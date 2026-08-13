# frozen_string_literal: true

module WorkloadPaths
  class Path1723
    INDEX = 1723
    MODEL_OFFSETS = [107, 108, 65, 23, 174, 187, 64, 122].freeze
    SALT = 30746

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
