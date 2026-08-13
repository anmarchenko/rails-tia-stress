# frozen_string_literal: true

module WorkloadPaths
  class Path2683
    INDEX = 2683
    MODEL_OFFSETS = [82, 65, 132, 67].freeze
    SALT = 85648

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
