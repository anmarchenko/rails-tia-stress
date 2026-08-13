# frozen_string_literal: true

module WorkloadPaths
  class Path6102
    INDEX = 6102
    MODEL_OFFSETS = [185, 101, 117, 89, 178].freeze
    SALT = 45458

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
