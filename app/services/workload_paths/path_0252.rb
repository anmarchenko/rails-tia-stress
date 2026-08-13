# frozen_string_literal: true

module WorkloadPaths
  class Path0252
    INDEX = 252
    MODEL_OFFSETS = [160, 198, 196, 99, 142, 51, 25, 161].freeze
    SALT = 14579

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
