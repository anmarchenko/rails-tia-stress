# frozen_string_literal: true

module WorkloadPaths
  class Path5797
    INDEX = 5797
    MODEL_OFFSETS = [162, 12, 54, 97, 196, 44, 153, 24, 82, 84, 34, 0].freeze
    SALT = 75923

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
