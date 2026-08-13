# frozen_string_literal: true

module WorkloadPaths
  class Path6873
    INDEX = 6873
    MODEL_OFFSETS = [15, 112, 93, 139, 106, 46, 14, 151, 42, 72].freeze
    SALT = 24452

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
