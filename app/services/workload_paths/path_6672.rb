# frozen_string_literal: true

module WorkloadPaths
  class Path6672
    INDEX = 6672
    MODEL_OFFSETS = [52, 70, 74, 83, 111, 85, 185, 71, 136, 122, 155].freeze
    SALT = 60293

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
