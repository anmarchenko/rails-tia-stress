# frozen_string_literal: true

module WorkloadPaths
  class Path5018
    INDEX = 5018
    MODEL_OFFSETS = [91, 180, 80, 21, 17, 194].freeze
    SALT = 62628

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
