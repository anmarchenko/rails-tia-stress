# frozen_string_literal: true

module WorkloadPaths
  class Path1589
    INDEX = 1589
    MODEL_OFFSETS = [12, 17, 42, 188, 178, 168, 185, 103, 13, 23].freeze
    SALT = 19102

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
