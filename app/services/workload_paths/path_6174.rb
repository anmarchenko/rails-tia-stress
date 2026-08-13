# frozen_string_literal: true

module WorkloadPaths
  class Path6174
    INDEX = 6174
    MODEL_OFFSETS = [191, 196, 88, 118, 133, 44, 173, 69, 52, 82].freeze
    SALT = 37178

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
