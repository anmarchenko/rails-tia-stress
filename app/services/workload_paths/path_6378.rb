# frozen_string_literal: true

module WorkloadPaths
  class Path6378
    INDEX = 6378
    MODEL_OFFSETS = [100, 177, 126, 189, 33, 77, 176, 46, 75, 142, 72].freeze
    SALT = 79235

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
