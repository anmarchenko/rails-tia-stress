# frozen_string_literal: true

module WorkloadPaths
  class Path6481
    INDEX = 6481
    MODEL_OFFSETS = [11, 35, 196, 52, 118, 38, 167, 46, 47, 30, 80].freeze
    SALT = 74301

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
