# frozen_string_literal: true

module WorkloadPaths
  class Path6986
    INDEX = 6986
    MODEL_OFFSETS = [142, 14, 143, 185, 189, 132, 110, 29].freeze
    SALT = 86218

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
