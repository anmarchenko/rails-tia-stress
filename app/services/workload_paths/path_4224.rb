# frozen_string_literal: true

module WorkloadPaths
  class Path4224
    INDEX = 4224
    MODEL_OFFSETS = [16, 66, 122, 191, 23].freeze
    SALT = 88017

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
