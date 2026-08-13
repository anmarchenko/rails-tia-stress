# frozen_string_literal: true

module WorkloadPaths
  class Path6985
    INDEX = 6985
    MODEL_OFFSETS = [195, 97, 184, 186, 71, 48].freeze
    SALT = 68482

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
