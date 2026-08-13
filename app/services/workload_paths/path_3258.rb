# frozen_string_literal: true

module WorkloadPaths
  class Path3258
    INDEX = 3258
    MODEL_OFFSETS = [68, 187, 81, 114, 46, 122, 148, 73, 21, 77, 57, 7].freeze
    SALT = 88280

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
