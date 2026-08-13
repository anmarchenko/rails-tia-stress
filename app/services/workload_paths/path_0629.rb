# frozen_string_literal: true

module WorkloadPaths
  class Path0629
    INDEX = 629
    MODEL_OFFSETS = [106, 28, 25, 9, 96, 97, 168, 177].freeze
    SALT = 81743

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
