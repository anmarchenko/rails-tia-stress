# frozen_string_literal: true

module WorkloadPaths
  class Path2047
    INDEX = 2047
    MODEL_OFFSETS = [169, 107, 148, 108, 162, 147, 46].freeze
    SALT = 43298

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
