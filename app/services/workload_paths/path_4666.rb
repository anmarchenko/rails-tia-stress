# frozen_string_literal: true

module WorkloadPaths
  class Path4666
    INDEX = 4666
    MODEL_OFFSETS = [129, 34, 76, 73, 101, 21, 23, 17, 65].freeze
    SALT = 16733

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
