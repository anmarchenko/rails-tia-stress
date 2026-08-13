# frozen_string_literal: true

module WorkloadPaths
  class Path6407
    INDEX = 6407
    MODEL_OFFSETS = [156, 122, 192, 177, 16, 43, 181, 33, 6, 30, 67, 147].freeze
    SALT = 81363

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
