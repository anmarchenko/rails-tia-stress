# frozen_string_literal: true

module WorkloadPaths
  class Path6417
    INDEX = 6417
    MODEL_OFFSETS = [134, 95, 15, 16, 186, 103, 148, 56].freeze
    SALT = 87734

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
