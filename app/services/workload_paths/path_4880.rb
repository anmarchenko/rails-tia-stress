# frozen_string_literal: true

module WorkloadPaths
  class Path4880
    INDEX = 4880
    MODEL_OFFSETS = [54, 131, 40, 19, 26, 79].freeze
    SALT = 43792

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
