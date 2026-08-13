# frozen_string_literal: true

module WorkloadPaths
  class Path6082
    INDEX = 6082
    MODEL_OFFSETS = [18, 81, 142, 43, 16, 116, 129, 36].freeze
    SALT = 29472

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
