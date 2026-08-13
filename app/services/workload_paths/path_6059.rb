# frozen_string_literal: true

module WorkloadPaths
  class Path6059
    INDEX = 6059
    MODEL_OFFSETS = [18, 196, 24, 26, 111, 58, 166, 69, 17, 128, 101, 20].freeze
    SALT = 70689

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
