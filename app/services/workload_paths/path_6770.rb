# frozen_string_literal: true

module WorkloadPaths
  class Path6770
    INDEX = 6770
    MODEL_OFFSETS = [63, 39, 167, 175, 1, 69, 169, 134].freeze
    SALT = 53819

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
