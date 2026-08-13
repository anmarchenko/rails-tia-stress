# frozen_string_literal: true

module WorkloadPaths
  class Path3774
    INDEX = 3774
    MODEL_OFFSETS = [137, 93, 40, 173, 175, 142, 57, 122, 144].freeze
    SALT = 80514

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
