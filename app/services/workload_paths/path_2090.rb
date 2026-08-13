# frozen_string_literal: true

module WorkloadPaths
  class Path2090
    INDEX = 2090
    MODEL_OFFSETS = [191, 75, 37, 104, 152, 189, 89, 159, 28, 67].freeze
    SALT = 37501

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
