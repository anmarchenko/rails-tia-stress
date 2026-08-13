# frozen_string_literal: true

module WorkloadPaths
  class Path5398
    INDEX = 5398
    MODEL_OFFSETS = [173, 154, 17, 18, 79, 149, 102, 132, 131, 197].freeze
    SALT = 11629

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
