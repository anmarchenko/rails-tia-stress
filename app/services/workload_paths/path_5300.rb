# frozen_string_literal: true

module WorkloadPaths
  class Path5300
    INDEX = 5300
    MODEL_OFFSETS = [69, 13, 192, 98, 104, 99, 40, 68, 17, 143, 178, 138].freeze
    SALT = 70039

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
