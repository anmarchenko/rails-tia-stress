# frozen_string_literal: true

module WorkloadPaths
  class Path6816
    INDEX = 6816
    MODEL_OFFSETS = [53, 129, 27, 15, 137, 58, 5].freeze
    SALT = 26368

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
