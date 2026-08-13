# frozen_string_literal: true

module WorkloadPaths
  class Path4734
    INDEX = 4734
    MODEL_OFFSETS = [192, 133, 144, 148, 18, 54, 152, 151, 122, 8, 193].freeze
    SALT = 65861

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
